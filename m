From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requesting Electron on darwin
Date: Thu, 28 Nov 2024 11:05:28 +0000
Message-ID: <357731.c2505851397@nixpkgs.nixlore.dev>
In-Reply-To: <357731@nixpkgs.nixlore.dev>
References: <357731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357731#issuecomment-2505851397
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The website shows this because the website evaluates the meta tags on a linux machine. 
On linux electron = electron-source (which only works on linux) and on darwin electron = electron-bin (which has support for both platforms).

While I agree that darwin should ideally try to use electron-source, using electron-bin is fine, since it at least works.
