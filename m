From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artifacts-credprovider: init at 1.3.0
Date: Tue, 29 Oct 2024 19:51:35 +0000
Message-ID: <352009.c2445198030@nixpkgs.nixlore.dev>
In-Reply-To: <352009@nixpkgs.nixlore.dev>
References: <352009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352009#issuecomment-2445198030
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't packaged too many dotnet applications the proper way here, I see with this setup

outputFiles = [ "netcore/*" ];
![image](https://github.com/user-attachments/assets/0d0ce0ef-2d1b-4749-a4e6-99ab8961b78f)

outputFiles = [ "netcore/CredentialProvider.Microsoft/*" ];
![image](https://github.com/user-attachments/assets/43247789-d165-48de-b34f-430e38d07983)
