From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Thu, 01 Aug 2024 21:55:18 +0000
Message-ID: <303010.c2264078870@nixpkgs.nixlore.dev>
In-Reply-To: <303010@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#issuecomment-2264078870
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It finally failed again on Darwin. Failing to find Carbon/Carbon.h still, despite me including it. If you have access to Darwin, could you work on that? If not, I'll just limit this to only Linux systems.
