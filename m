From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Davis default configuration doesn't typecheck / nginx config can't be disabled
Date: Tue, 20 May 2025 13:26:12 +0000
Message-ID: <317303.c2894408415@nixpkgs.nixlore.dev>
In-Reply-To: <317303@nixpkgs.nixlore.dev>
References: <317303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317303#issuecomment-2894408415
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, sorry it took me so long to get to this. 

I've addressed all of the above concerns in https://github.com/NixOS/nixpkgs/pull/409068

- mail dsn is no longer required
- logging is fixed
- nginx virtual host exists by default but can be disabled properly by settings `nginx = null;`

Please give it a test if you can.

Thanks for your patience. Davis is a great piece of software my family and I use every day!
