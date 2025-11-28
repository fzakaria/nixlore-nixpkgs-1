From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains: rename pycharm-professional to pycharm, prepare community deprecation
Date: Fri, 28 Nov 2025 22:26:26 +0000
Message-ID: <412971.c3590636362@nixpkgs.nixlore.dev>
In-Reply-To: <412971@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971#issuecomment-3590636362
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I learned today that this also affects IDEA. There is only one product now, with OSS still buildable but just as with PyCharm I'm not sure what that entirely means. From the graphic below it seems like the OSS versions are something different than what community was. 

https://blog.jetbrains.com/idea/2025/07/intellij-idea-unified-distribution-plan/

https://blog.jetbrains.com/wp-content/uploads/2025/10/AD_4nXcxDXSX1AFFsk_FYAyjS1E1pTsC112LutXZzgLZx4fGw-pm_OwZeeTBReOvxWIqcAbRdN6CvQywz8xQxJ2KmwG1Url7GzSXSOnUta5wEssY56eXFi2MY2yPe9370dYvQ5vXIjqvyg.png

With that it might make more sense to name them `pycharm` and `pycharm-oss` etc.? 

Does anybody know more or has thoughts about my proposal above? 

@leona-ya @thiagokokada @jamesward 

We also really should remove the discontinued IDEs.

I suggest we move forward to have things switched over for 26.05. We could also do this for 25.11 even if that releases next week, since otherwise I could see this as hard to maintain next cycle if we support unstable with the changes and 25.11 without...
