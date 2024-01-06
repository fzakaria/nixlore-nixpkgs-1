From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] pdal + friends update
Date: Sat, 06 Jan 2024 07:11:46 +0000
Message-ID: <279020.c1879578985@nixpkgs.nixlore.dev>
In-Reply-To: <279020@nixpkgs.nixlore.dev>
References: <279020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279020#issuecomment-1879578985
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the problem is that PDAL itself also no longer builds on staging-next with the libxml update. I guess we can try backporting the changes instead. Anyway, I'll just let you take it from here - this was something I did on a lark without really understanding the ecosystem.
