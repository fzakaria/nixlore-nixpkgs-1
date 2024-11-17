From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord with Vencord not working/ app is damaged
Date: Sun, 17 Nov 2024 17:25:31 +0000
Message-ID: <355950.c2481392321@nixpkgs.nixlore.dev>
In-Reply-To: <355950@nixpkgs.nixlore.dev>
References: <355950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355950#issuecomment-2481392321
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo GREAT NEWS :) I fixed it.

So the issue was i have to follow nixpkgs like this…
```
    nixcord = {
      url = "github:kaylorben/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };
```

Apparently, my home manager version and nixpkgs version are mismatched, and i didn't get an error for that until i added the follow.
