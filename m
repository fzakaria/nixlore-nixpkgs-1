From: "shad0wcrawl3r" <shad0wcrawl3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Tue, 05 Mar 2024 16:11:14 +0000
Message-ID: <291451.c1979129666@nixpkgs.nixlore.dev>
In-Reply-To: <291451@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#issuecomment-1979129666
X-GitHub-Login: shad0wcrawl3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I tried building deb first but ran into the login issue  

I don't seem to have the issue while building on my system. For me, the deb version worked fine as well. I could login without any issues, and as far as I can tell, the application works perfectly okay. 
Looking that the console however, I can find some error regarding Graphics stuff but it does not harm the function of the application. Reading through the logs, it seems that the `libGL.so.1` is not being found. Since I can use the application fine without issues, I personally am going to ignore it for the sake of my own sanity.
