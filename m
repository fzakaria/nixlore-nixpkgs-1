From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-outdated: don't build for EOL sdks
Date: Mon, 02 Dec 2024 14:32:46 +0000
Message-ID: <361048.c2511703868@nixpkgs.nixlore.dev>
In-Reply-To: <361048@nixpkgs.nixlore.dev>
References: <361048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361048#issuecomment-2511703868
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for agreeing with my opinion and sorry you had to scrap the previous change!
> 
> LGTM!

Thanks! No worries - we should definitely prefer source builds over binaries. I didn't realize how easy patches were to do, so I learnt something new today :)

FYI, I upstreamed the changes too:
https://github.com/dotnet-outdated/dotnet-outdated/pull/613
