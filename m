From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer, singularity: inherit meta.position from src
Date: Thu, 14 Mar 2024 15:26:00 +0000
Message-ID: <295828.c1997719225@nixpkgs.nixlore.dev>
In-Reply-To: <295828@nixpkgs.nixlore.dev>
References: <295828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295828#issuecomment-1997719225
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already know that overriding `meta.position` doesn't work (#295907). However, specifying `meta.position = src.meta.position` doesn't seem to work, either.
