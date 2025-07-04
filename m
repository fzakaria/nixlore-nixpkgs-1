From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Fri, 04 Jul 2025 08:51:33 +0000
Message-ID: <387337.r2986151731@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#pullrequestreview-2986151731
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this patch today on a project where it was running into the `failed to create symbolic link` error and it fixed it successfully.

EDIT: Though I'm now running into an error like this:
```
 error: failed to select a version for the requirement `cfg-if = "^1.0"` (locked to 1.0.0)
```

Not sure if this is related to the fetching or not

EDIT: forget about it. This seems to be an unrelated issue
