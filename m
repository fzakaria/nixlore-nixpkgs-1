From: "morten-b" <morten-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Rider 2024.3 can not resolve the dotnet sdk
Date: Wed, 04 Dec 2024 18:10:40 +0000
Message-ID: <358171.c2518183893@nixpkgs.nixlore.dev>
In-Reply-To: <358171@nixpkgs.nixlore.dev>
References: <358171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358171#issuecomment-2518183893
X-GitHub-Login: morten-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue as well. Couldn't get it fixed with the configuration sample from above, but release-24.11 branch is working for me now after fixes have been backported recently. Using flakes. I'm not sure if there would be any delays for channels.
