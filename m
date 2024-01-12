From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-common: Enable Lomiri features
Date: Fri, 12 Jan 2024 18:28:24 +0000
Message-ID: <262118.c1889767055@nixpkgs.nixlore.dev>
In-Reply-To: <262118@nixpkgs.nixlore.dev>
References: <262118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262118#issuecomment-1889767055
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that it was a network proxy problem that caused the dependency download to fail, so I deleted the previous `nixpkgs-review`.
