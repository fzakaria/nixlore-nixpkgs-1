From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norisk-client: init at 0.5.10
Date: Mon, 21 Oct 2024 17:25:34 +0000
Message-ID: <349304.c2427311240@nixpkgs.nixlore.dev>
In-Reply-To: <349304@nixpkgs.nixlore.dev>
References: <349304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349304#issuecomment-2427311240
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BachErik  Check for a /result/bin folder that is generated after the build and then run the program by writing ./{program_name}
