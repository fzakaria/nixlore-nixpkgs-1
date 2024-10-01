From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamspeak_client: update pluginsdk
Date: Tue, 01 Oct 2024 08:32:15 +0000
Message-ID: <344608.c2385130787@nixpkgs.nixlore.dev>
In-Reply-To: <344608@nixpkgs.nixlore.dev>
References: <344608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344608#issuecomment-2385130787
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we use that as source? https://github.com/teamspeak/ts3client-pluginsdk

It's the link on their website for the pluginsdk (it's quite new linked there)


Edit: nvm, as we are just grabbing the SDK for the logo, which is not inside the gitrepo) we might want to use https://files.teamspeak-services.com/releases/sdk/3.3.1/ts_sdk_3.3.1.zip which seems to be another (new) link on their website (see download section -> https://www.teamspeak.com/en/downloads/#sdk )
