From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vkcapture: 1.4.7 -> 1.5.0
Date: Tue, 26 Mar 2024 17:41:05 +0000
Message-ID: <277671.c2021082801@nixpkgs.nixlore.dev>
In-Reply-To: <277671@nixpkgs.nixlore.dev>
References: <277671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277671#issuecomment-2021082801
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of dlopen calls in https://github.com/nowrep/obs-vkcapture/blob/a67f3fafea42606895cd7fef134496724f104974/src/glinject.c, we shall patch them all.
