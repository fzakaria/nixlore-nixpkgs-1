From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-filemanager-app: init at 1.0.4
Date: Fri, 07 Jun 2024 09:18:36 +0000
Message-ID: <316240.rc1630921226@nixpkgs.nixlore.dev>
In-Reply-To: <316240.patch.4a495ec755c8@nixpkgs.nixlore.dev>
References: <316240@nixpkgs.nixlore.dev> <316240.patch.4a495ec755c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316240#discussion_r1630921226
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -516,6 +516,7 @@ in {
>    lxd-image-server = handleTest ./lxd-image-server.nix {};
>    #logstash = handleTest ./logstash.nix {};
>    lomiri = handleTest ./lomiri.nix {};
> +  lomiri-filemanager-app = handleTest ./lomiri-filemanager-app.nix {};

Can you please use `runTest` instead?
```suggestion
  lomiri-filemanager-app = runTest ./lomiri-filemanager-app.nix;
```
