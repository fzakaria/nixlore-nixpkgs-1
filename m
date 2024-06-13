From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 07:43:58 +0000
Message-ID: <318511.c2164869214@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2164869214
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a chat with @wegank and we both agreed, that we should merge this change as otherwise it feels like being hostile to a certain part of the community that relies on this software. For people that feel strong around having the old name, they can switch back to in the same way other people currently have to work around to fix it.
The dotnet community seems to have done their part and fixed the issue: https://github.com/Azure/azure-sdk-for-net/pull/44386 but this won't fix old nixpkgs versions or the situation in short term. This would also render old binary cache generations that we keep around while paying a significant amount of money, useless.
