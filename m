From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Wed, 29 Jan 2025 13:45:36 +0000
Message-ID: <377696.c2621694044@nixpkgs.nixlore.dev>
In-Reply-To: <377696@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#issuecomment-2621694044
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unwrapped clang shouldn't do stuff like adding architecture related args like wrapped one does, right? I wonder if this could also fix building on Darwin
