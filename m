From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo_5: Init at 5.0.2
Date: Fri, 05 Jan 2024 13:57:55 +0000
Message-ID: <278896.c1878709216@nixpkgs.nixlore.dev>
In-Reply-To: <278896@nixpkgs.nixlore.dev>
References: <278896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278896#issuecomment-1878709216
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vote against backporting this. AFAIK there’re some breaking changes in this upgrade and as far as I understand [the LTS Announcement](https://matomo.org/blog/2016/01/announcing-long-term-support-in-matomo-the-analytics-platform-for-your-mission-critical-projects) they still publish security updates for 4.x longer than the EOL of NixOS 23.11
