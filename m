From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: mark as broken on darwin
Date: Fri, 07 Jun 2024 14:50:47 +0000
Message-ID: <312987.c2155004548@nixpkgs.nixlore.dev>
In-Reply-To: <312987@nixpkgs.nixlore.dev>
References: <312987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312987#issuecomment-2155004548
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is intentional. We currently only have 10.x and 11.0 SDKs. @reckenrode is working on updating us to newer versions, which should unblock Qt again.
