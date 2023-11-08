From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Wed, 08 Nov 2023 11:40:22 +0000
Message-ID: <265368.rc1386486220@nixpkgs.nixlore.dev>
In-Reply-To: <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1386486220
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.md b/nixos/modules/services/matrix/maubot.md
> @@ -0,0 +1,103 @@
> [...]
> +
> +   ```yaml
> +   admins:
> +       admin_username: $2b$12$g.oIStUeUCvI58ebYoVMtO/vb9QZJo81PsmVOomHiNCFbh0dJpZVa
> +   ```
> +
> +   Where `admin_username` is your username, and `$2b...` is the bcrypted
> +   password.

```suggestion
   ```yaml
   admins:
       admin_username: foobar
   ```

   Where `admin_username` is your username, and `foobar` is the bcrypt-encrypted
   password.
```
