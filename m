From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gpredict
Date: Tue, 12 Aug 2025 18:00:57 +0000
Message-ID: <425346.c3180424436@nixpkgs.nixlore.dev>
In-Reply-To: <425346@nixpkgs.nixlore.dev>
References: <425346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425346#issuecomment-3180424436
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't repro.

```
❯ nix-shell -p gpredict

~ via  impure (shell)
❯ gpredict

(gpredict:295479): GLib-CRITICAL **: 14:01:06.397: Source ID 9 was not found when attempting to remove it
```

I'll update my nixpkgs and check again.

---

Updated nixpkgs. Still can't repro.

---

Checked hydra, hydra seems to be happy. I'm closing this. LMK if you can still repro and I'll reopen.

https://hydra.nixos.org/eval/1817613?filter=gpredict&compare=1817598&full=
