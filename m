From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tor-browser: 13.0.8 -> 13.0.9, mullvad-browser: 13.0.7 -> 13.0.9
Date: Tue, 23 Jan 2024 22:07:22 +0000
Message-ID: <283289.c1907000476@nixpkgs.nixlore.dev>
In-Reply-To: <283289@nixpkgs.nixlore.dev>
References: <283289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283289#issuecomment-1907000476
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Web browsing, audio, and video work in both applications.

Good to know that it works for you. Then the segfault is just some issue specific to my setup.
I'm currently running a bisect to investigate further, but I'd say this PR can already be merged.
