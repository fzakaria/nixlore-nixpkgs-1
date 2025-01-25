From: "deepanchal" <deepanchal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Sat, 25 Jan 2025 18:12:55 +0000
Message-ID: <375376.c2614052706@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2614052706
X-GitHub-Login: deepanchal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having a similar issue when updating my system flake. I am also seeing `nixpkgs_2` in my flake lockfile when updating my nixpkgs to any of these commits (nixos-unstable: 0aa475546ed21629c4f5bbf90e38c846a99ec9e9 or latest master 841148466feb7c6741fc665142895a08eacdb4bc). In my case, `nixos-rebuild --switch` works fine, but when I boot into newly created generation, I get the following error:

```
...
Starting Switch Root...
Refusing to run in unsupported environment where /usr/ is not populated
systemd[1]: Freezing execution.
...
```

![Image](https://github.com/user-attachments/assets/8b8952a5-7545-443e-ac43-28308181b594)
