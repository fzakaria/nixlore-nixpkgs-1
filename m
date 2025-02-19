From: "ohbe1jacobi" <ohbe1jacobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bisq2: tor not installed error
Date: Wed, 19 Feb 2025 00:00:49 +0000
Message-ID: <383121.c2667191105@nixpkgs.nixlore.dev>
In-Reply-To: <383121@nixpkgs.nixlore.dev>
References: <383121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383121#issuecomment-2667191105
X-GitHub-Login: ohbe1jacobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to modify your command because this is installed to my user file:

```
PATH=/nix/store/pvavd8yj46bhnd6rcki1j45yxvql3sjg-tor-0.4.8.14/bin /etc/profiles/per-user/*user*/bin/bisq2
```

But it launched successfully.  Thank you.
