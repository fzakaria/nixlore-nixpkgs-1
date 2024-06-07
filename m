From: "Spatenheinz" <Spatenheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker build does not work
Date: Fri, 07 Jun 2024 07:12:07 +0000
Message-ID: <317765.c2154232443@nixpkgs.nixlore.dev>
In-Reply-To: <317765@nixpkgs.nixlore.dev>
References: <317765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317765#issuecomment-2154232443
X-GitHub-Login: Spatenheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know why that is? It seems like a poor choice to "override" a common command.
It looks like it is also broken on 23.11 but not on 23.05. I will look into where this aliasing occurs, when time allow it.
