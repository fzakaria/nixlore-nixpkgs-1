From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Thu, 19 Dec 2024 23:15:59 +0000
Message-ID: <347350.c2555937664@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-2555937664
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devurandom Have you tried making an empty folder at ~/.mozilla, then enabling the browser integration option inside of the bitwarden desktop app?

https://github.com/bitwarden/clients/blob/69d42a73e38822d3bed53a08cdd09457b9b7a65d/apps/desktop/src/main/native-messaging.main.ts
this is where the native messaging file is generated. not sure what the best way to include this in the derivation is, I suppose we can simply generate it and include a copy in the derivation source?
