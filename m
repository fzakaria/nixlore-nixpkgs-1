From: "iKramp" <iKramp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gns3-server: gns3 server fails to find qemu binary when running as a service
Date: Sat, 05 Apr 2025 11:35:29 +0000
Message-ID: <395811.c2780675744@nixpkgs.nixlore.dev>
In-Reply-To: <395811@nixpkgs.nixlore.dev>
References: <395811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395811#issuecomment-2780675744
X-GitHub-Login: iKramp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround, no clue why this works, but it does for now. Install both the service AND the regular package of gns3-server. Then, before using gns3 stop the service, and use the local server. Apparently there is something in the service installation code that allows the non-service to function without the ubridge error

(edit) even this workaround doesn't work for me now and i'm not sure how i got it to such a weird state earlier
