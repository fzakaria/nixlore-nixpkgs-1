From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ludusavi: can't find rclone
Date: Mon, 26 May 2025 22:09:17 +0000
Message-ID: <411175.c2910693628@nixpkgs.nixlore.dev>
In-Reply-To: <411175@nixpkgs.nixlore.dev>
References: <411175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411175#issuecomment-2910693628
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, but it was a config issue on my end. I had not updated
```
apps:
  rclone:
    path: ...
```
in ludusavi's config after switching to the home-manager nixos module, so the path was invalid.
