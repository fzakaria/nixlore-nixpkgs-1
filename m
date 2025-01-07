From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 17:22:46 +0000
Message-ID: <368138.c2575847001@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#issuecomment-2575847001
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > BTW, I think this derivation would make more sense if it was 2 separate files instead
> 
> Why? The difference is just the folder path. Upstream tries to keep them similar
> 
> The difference between them is just the tauri version (v1 vs v2)

Not just the folder path, there are differences in the dependencies and you even added a helper (`app-type-either`) to smooth out the differences. But this just made the whole derivation messy, and considering that legacy will not change in the future I think just splitting the derivations would be easier.
