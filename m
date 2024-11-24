From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack_master: init at 2.14.1
Date: Sun, 24 Nov 2024 18:35:35 +0000
Message-ID: <319545.rc1855509777@nixpkgs.nixlore.dev>
In-Reply-To: <319545.patch.7da129009385@nixpkgs.nixlore.dev>
References: <319545@nixpkgs.nixlore.dev> <319545.patch.7da129009385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319545#discussion_r1855509777
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stack_master/package.nix b/pkgs/by-name/st/stack_master/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description     = "StackMaster is a CLI tool to manage CloudFormation stacks.";
> +    homepage        = "https://github.com/envato/stack_master";
> +    license         = licenses.mit;
> +    maintainers     = with maintainers; [

```suggestion
  meta = {
    description = "CLI tool to manage CloudFormation stacks";
    homepage = "https://github.com/envato/stack_master";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
```
