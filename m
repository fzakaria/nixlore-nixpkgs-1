From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:32:20 +0000
Message-ID: <530353.r4489740786@nixpkgs.nixlore.dev>
In-Reply-To: <530353@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#pullrequestreview-4489740786
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612233220.V3VTAZ_ad1sDaJQqcn5qUUSlNVS-56xmJC7FbzSHsaI@z>

Thank you for your first contribution to nixpkgs, welcome!

Now, I have a couple nits/suggestions. Also your commits are split up correctly, but the titles should be:
```
maintainers: add DimseBoms
python3Packages.jack-client: init at 0.5.5
cable: init at 0.10.9
```

Also, I don't think your entry in `maintainer-list.nix` is correctly formatted. Fix that with `nix-shell --cmd treefmt` or by running `nixfmt` manually on applicable files.
