From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sun, 27 Oct 2024 22:20:51 +0000
Message-ID: <351392.r2397638989@nixpkgs.nixlore.dev>
In-Reply-To: <351392@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#pullrequestreview-2397638989
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM: builds and gui starts.

Further room for improvement but not necessary right now:

- add desktop item file, see https://github.com/greatscottgadgets/packetry/tree/main/appimage/dist
- maybe enable non gui checks, see separate comment

@carlossless: could you mark the code comments as resolved (minus `preCheck`), thanks

Reviewed-by: zi3m5f <zi3m5f@users.noreply.github.com>
