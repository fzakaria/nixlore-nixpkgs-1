From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlfut: init at 1.1.0
Date: Fri, 17 Nov 2023 14:11:12 +0000
Message-ID: <268106.c1816500174@nixpkgs.nixlore.dev>
In-Reply-To: <268106@nixpkgs.nixlore.dev>
References: <268106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268106#issuecomment-1816500174
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the hash is off? When I tried building, it wanted `sha256-Ta0nCVD8N1k88sCdN4RhcugBgkQE7NdclCUtubgS6HM=` instead of `sha256-e0N8vQgR5Lte3eNiTu9d7O6m0i3zAPu67yMpy3HqAlo=`. 

After fixing that though, everything seems to work. Nice work!
