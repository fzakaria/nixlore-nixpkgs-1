From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Pureref
Date: Sat, 17 Aug 2024 17:13:02 +0000
Message-ID: <335376.c2294916580@nixpkgs.nixlore.dev>
In-Reply-To: <335376@nixpkgs.nixlore.dev>
References: <335376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335376#issuecomment-2294916580
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your downloaded file:
`PureRef-2.0.0_x64.appimage`
File mentioned in warning:
`PureRef-1.11.1_x64.Appimage`
Seems like you can change downloaded version at the top left on pureref website.

Also you are using EOL version of nixos (`nixos-23.11.7777.7144d6241f02`), you may want to update to one of the current versions (`nixos-24.05` or `nixos-unstable`).
`pureref` was converted to autodownload a while ago, thought current version is still `1.11.1`
