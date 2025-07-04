From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 5.15.4 -> 5.16.4, update forks
Date: Fri, 04 Jul 2025 11:36:58 +0000
Message-ID: <421830.c3035783696@nixpkgs.nixlore.dev>
In-Reply-To: <421830@nixpkgs.nixlore.dev>
References: <421830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421830#issuecomment-3035783696
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

materialgram needs an update, kotatogram and 64gram need those deps added to their build inputs. Not sure whether there's any sense to add the postPatch part to them given that libtgvoip code is not reachable without an interlocutor with a client using libtgvoip.

Ayugram perhaps lags behind... so either wait or add the deps to it with a comment to remove on update?

FWIW, [64gram is EOL](https://t.me/tg_x64/1327)
