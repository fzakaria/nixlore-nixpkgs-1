From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad: add meta.mainProgram
Date: Fri, 17 May 2024 18:07:32 +0000
Message-ID: <312486.r2064107005@nixpkgs.nixlore.dev>
In-Reply-To: <312486@nixpkgs.nixlore.dev>
References: <312486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312486#pullrequestreview-2064107005
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you remove `with lib;` too and use `lib.` explicitly while you are at it?
