From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Missing runtime dependencies for gitwatch
Date: Thu, 16 Jan 2025 14:55:02 +0000
Message-ID: <374317.c2595944171@nixpkgs.nixlore.dev>
In-Reply-To: <374317@nixpkgs.nixlore.dev>
References: <374317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374317#issuecomment-2595944171
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that there is an opti in your branches, quite sure we don't want to merge a master to release branch 

What to do was kinda described already here: https://github.com/NixOS/nixpkgs/pull/374287#issuecomment-2595833768

Normally you want to fix it first on unstable (so in that case master) and then back port if reasonable (which is done by a label assignment and then a bit does magic)
