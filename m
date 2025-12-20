From: "bana-io" <bana-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bubblewrap:
Date: Sat, 20 Dec 2025 21:47:44 +0000
Message-ID: <399300.c3678145770@nixpkgs.nixlore.dev>
In-Reply-To: <399300@nixpkgs.nixlore.dev>
References: <399300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399300#issuecomment-3678145770
X-GitHub-Login: bana-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try:

```sh
echo 0 | sudo tee /proc/sys/kernel/apparmor_restrict_unprivileged_userns
```

I was experiencing, I think, the same error.
