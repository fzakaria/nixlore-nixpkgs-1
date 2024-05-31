From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: init at 0-unstable-2024-03-02
Date: Fri, 31 May 2024 14:07:54 +0000
Message-ID: <292813.c2142284753@nixpkgs.nixlore.dev>
In-Reply-To: <292813@nixpkgs.nixlore.dev>
References: <292813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292813#issuecomment-2142284753
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got back into it and made a quick module to test the service. 
I can make it work but in order to do so you have to put in systemd service the working directory to `${src}/bin` which I don't know if it's good practice or not tbh.
