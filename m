From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyquaternion: Patch for numpy2 support
Date: Mon, 17 Feb 2025 02:12:32 +0000
Message-ID: <375540.c2661800094@nixpkgs.nixlore.dev>
In-Reply-To: <375540@nixpkgs.nixlore.dev>
References: <375540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375540#issuecomment-2661800094
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bbox fails with
```
bbox> Checking runtime dependencies for bbox-0.9.4-py3-none-any.whl
bbox>   - numpy<2.0.0,>=1.22.0 not satisfied by version 2.2.2
```
