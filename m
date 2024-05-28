From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polychromatic: 0.8.0 -> 0.9.1
Date: Tue, 28 May 2024 23:22:57 +0000
Message-ID: <306509.c2136259014@nixpkgs.nixlore.dev>
In-Reply-To: <306509@nixpkgs.nixlore.dev>
References: <306509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306509#issuecomment-2136259014
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added qt6.qtwayland to buildInputs and psmisc to propagatedBuildInputs. 

It runs fine on my 2016 blade, but it did so from the first commit. 

Do you think adding qt6.qtwayland this way is enough?
