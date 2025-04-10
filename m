From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: move to by-name, cleanup
Date: Thu, 10 Apr 2025 12:39:19 +0000
Message-ID: <397405.r2756531533@nixpkgs.nixlore.dev>
In-Reply-To: <397405@nixpkgs.nixlore.dev>
References: <397405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397405#pullrequestreview-2756531533
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

(Though I'm not very confident about unpinning protobuf and abseil, as or-tools 9.12 likely doesn't build with either protobuf 30 or abseil-cpp 202501 as is)

Reviewed-by: wegank <wegank@users.noreply.github.com>
