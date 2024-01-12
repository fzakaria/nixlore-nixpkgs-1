From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-common: Enable Lomiri features
Date: Fri, 12 Jan 2024 18:17:45 +0000
Message-ID: <262118.c1889753981@nixpkgs.nixlore.dev>
In-Reply-To: <262118@nixpkgs.nixlore.dev>
References: <262118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262118#issuecomment-1889753981
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review`s were deleted but ACK that `libayatana-common` -> `lomiri.lomiri-url-dispatcher` -> `lomiri.lomiri-app-launch` -> `lomiri.lomiri-api` is failing due to missing includes, needs https://gitlab.com/ubports/development/core/lomiri-api/-/commit/029b42a9b4d5467951595dff8bc536eb5a9e3ef7 (sigh).
