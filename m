From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron*: mark older versions as EOL
Date: Thu, 13 Jun 2024 09:38:34 +0000
Message-ID: <319252.c2165139073@nixpkgs.nixlore.dev>
In-Reply-To: <319252@nixpkgs.nixlore.dev>
References: <319252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319252#issuecomment-2165139073
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the intention when adding source-built electron was to keep around only non-EOL versions as source-built, so once they go EOL, it should be switched over to the binary version (which should also be marked as EOL) as done in #319415
