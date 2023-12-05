From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler: fix hash
Date: Tue, 05 Dec 2023 23:19:56 +0000
Message-ID: <272373.rc1416392899@nixpkgs.nixlore.dev>
In-Reply-To: <272373.patch.fc5909d3dce1@nixpkgs.nixlore.dev>
References: <272373@nixpkgs.nixlore.dev> <272373.patch.fc5909d3dce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272373#discussion_r1416392899
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -24,7 +24,7 @@ in rec {
>        # "Server does not allow request for unadvertised object"
>        deepClone = true;

```suggestion
```
