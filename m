From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mrustc: 0.10.1 -> 0.11.2
Date: Tue, 12 Aug 2025 20:16:34 +0000
Message-ID: <375039.c3180888411@nixpkgs.nixlore.dev>
In-Reply-To: <375039@nixpkgs.nixlore.dev>
References: <375039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375039#issuecomment-3180888411
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to merge this, as it reduces a potential fully-from-source bootstrap chain for rust from 1.54+ to 1.74+, removing about 20 versions from the chain, and potential hours of CI time if we get a full-source bootstrap.
