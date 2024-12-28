From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Sat, 28 Dec 2024 19:09:47 +0000
Message-ID: <368638.r2524786014@nixpkgs.nixlore.dev>
In-Reply-To: <368638@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638#pullrequestreview-2524786014
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does a source build not work on Darwin? What’s the error? IMO, having the source provenance be wildly different on different platforms is not desirable, and I think a separate `bitwarden-desktop-bin` would be preferred, especially as there’s nearly-zero code sharing between the two.

See also https://github.com/NixOS/nixpkgs/pull/303417.
