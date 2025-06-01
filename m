From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microsoft-identity-broker: something went wrong [1001]
Date: Sun, 01 Jun 2025 20:03:32 +0000
Message-ID: <401875.c2927804169@nixpkgs.nixlore.dev>
In-Reply-To: <401875@nixpkgs.nixlore.dev>
References: <401875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401875#issuecomment-2927804169
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jasper-war 
Turns out the java 11 with WebKit support was an incorrect path to take, as Ubuntu doesn't ship with such openjdk11 either. Turns out it starting from scratch and going through the missing .so files turned out to be the correct fix, and I'm now getting past this step during my enrollment process. Feel free to try this one out yourself
