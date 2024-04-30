From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Tue, 30 Apr 2024 15:45:46 +0000
Message-ID: <307123.c2085726711@nixpkgs.nixlore.dev>
In-Reply-To: <307123@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#issuecomment-2085726711
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also #296657 which mentions some breakage with the module (I haven't investigated it myself).

all the things mentioned there are fixed here
- serve changed to server
- SHIORI_HTTP_SECRET_KEY added as an option in the module
- And the database support, which is the main change.
