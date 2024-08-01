From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 20:47:16 +0000
Message-ID: <331491.r2213555993@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#pullrequestreview-2213555993
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It could also be a good idea to split the documentation and any additional non essential file in separate outputs.

I should also note that i get the following while starting the application:

```
libudev.so.1: cannot open shared object file: No such file or directory
 
Cannot open user://export_targets
Failed to open user://library/user.json
Failed to open user://library/user_brushes.json
```

The last three lines don't seem a problem, but I don't know about the first
