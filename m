From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dot-cursor:_Red_dot_cursor_for_everything_on_wi?= =?utf-8?q?ndows_and_linux,_desig=E2=80=A6?=
Date: Sat, 25 May 2024 13:48:16 +0000
Message-ID: <314556.rc1614678289@nixpkgs.nixlore.dev>
In-Reply-To: <314556.patch.323a0f0aa958@nixpkgs.nixlore.dev>
References: <314556@nixpkgs.nixlore.dev> <314556.patch.323a0f0aa958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314556#discussion_r1614678289
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/dot-cursor/default.nix b/pkgs/data/icons/dot-cursor/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Red dot cursor for everything on windows and linux, designed for simplicity and focus.";
> +    homepage = "https://github.com/id-ekaagr/dot-cursor";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [

```suggestion
    maintainers = with lib.maintainers; [
```
