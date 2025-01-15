From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Wed, 15 Jan 2025 01:55:08 +0000
Message-ID: <365718.c2591470072@nixpkgs.nixlore.dev>
In-Reply-To: <365718@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#issuecomment-2591470072
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I think this may have broken GPU acceleration for me! Confirmed with a git bisect of nixpkgs. I'm running an Nvidia P100. 

https://github.com/ollama/ollama/issues/8349#issuecomment-2590524501 @peperunas also seems to be running into this
