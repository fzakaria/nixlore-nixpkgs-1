From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmq: init at 1.4.4
Date: Sat, 05 Oct 2024 15:52:15 +0000
Message-ID: <346486.rc1788637073@nixpkgs.nixlore.dev>
In-Reply-To: <346486.patch.7985f2737e61@nixpkgs.nixlore.dev>
References: <346486@nixpkgs.nixlore.dev> <346486.patch.7985f2737e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346486#discussion_r1788637073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgmq.nix b/pkgs/servers/sql/postgresql/ext/pgmq.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  installPhase = ''
> +    install -D -t $out/share/postgresql/extension sql/*.sql
> +    install -D -t $out/share/postgresql/extension *.control
> +  '';
> +
> +  meta = with lib; {
> +    description = "A lightweight message queue. Like AWS SQS and RSMQ but on Postgres.";

```suggestion
    description = "Lightweight message queuel ike AWS SQS and RSMQ but on Postgres";
```
