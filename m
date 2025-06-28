From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-sendxmpp: init at 0.14.1
Date: Sat, 28 Jun 2025 10:02:17 +0000
Message-ID: <420727.rc2173192261@nixpkgs.nixlore.dev>
In-Reply-To: <420727.patch.044e1d941f6f@nixpkgs.nixlore.dev>
References: <420727@nixpkgs.nixlore.dev> <420727.patch.044e1d941f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420727#discussion_r2173192261
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-sendxmpp/package.nix b/pkgs/by-name/go/go-sendxmpp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Tool to send messages or files to an XMPP contact or MUC";
> +    homepage = "https://salsa.debian.org/mdosch/go-sendxmpp";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [

```suggestion
  meta = {
    description = "Tool to send messages or files to an XMPP contact or MUC";
    homepage = "https://salsa.debian.org/mdosch/go-sendxmpp";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [
```
