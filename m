From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 19 Jul 2024 23:48:33 +0000
Message-ID: <286658.c2240721673@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#issuecomment-2240721673
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed you added `jdk17` back. I managed to build it and run it without it. I did not add any jdk to the javahome flags, and used `jre` to set the java binary in the final executable, and it seems to be running fine. Pkl's docs state that you need JDK 17 *or higher*. Is there any other reason for you using it?
