From: "ArkieSoft" <ArkieSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak3_server: Refusing to build due to the service restarting too much
Date: Fri, 21 Feb 2025 01:36:07 +0000
Message-ID: <383194.c2673139147@nixpkgs.nixlore.dev>
In-Reply-To: <383194@nixpkgs.nixlore.dev>
References: <383194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383194#issuecomment-2673139147
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be a good idea, another thing that could be done which would be easier would be to put it in the notes for the ```dataDir``` option. Something like "Ensure the data directory you want to specify has recursive permissions for the "teamspeak" user, otherwise, it will not build"
