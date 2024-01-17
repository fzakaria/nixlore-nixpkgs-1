From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added postgres user password option
Date: Wed, 17 Jan 2024 19:41:13 +0000
Message-ID: <274837.c1896541240@nixpkgs.nixlore.dev>
In-Reply-To: <274837@nixpkgs.nixlore.dev>
References: <274837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274837#issuecomment-1896541240
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I'm concerned, the diff looks good. A test would've been nice to ensure it's working properly, and so it doesn't suddenly break in the future.

That being said, I've seen there's been a lot of fuzz around the different postgres `ensure*` options lately, so I'd like some input from other people involved. Would you mind having a look at this? @RaitoBezarius @Ma27
