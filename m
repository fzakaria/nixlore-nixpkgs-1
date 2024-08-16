From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: 0.9.0 -> 0.9.1
Date: Fri, 16 Aug 2024 17:01:32 +0000
Message-ID: <333507.c2293851388@nixpkgs.nixlore.dev>
In-Reply-To: <333507@nixpkgs.nixlore.dev>
References: <333507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333507#issuecomment-2293851388
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build on my pc but it took 32min (ryzen 5700x and 128gb ram so plenty) which feels very very excessive. 
I saw it spend a long time bouncing around 100% on one core during checkPhase so builds could be timing out on that part.
Since i dont have signing set up on my pc+trusted on the server, i cant easily move it across for testing but I can do it later if necessary. ![image](https://github.com/user-attachments/assets/6c4678e1-29db-422c-953a-397894cdd278)
