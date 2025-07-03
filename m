From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rundeck-cli: replace `jdk` with `jre11_minimal_headless`
Date: Thu, 03 Jul 2025 18:12:14 +0000
Message-ID: <422077.c3033138754@nixpkgs.nixlore.dev>
In-Reply-To: <422077@nixpkgs.nixlore.dev>
References: <422077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422077#issuecomment-3033138754
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My question is: Do you think it is OK to switch from a JDK to a JRE? It makes a significant difference when bundling the app in a container. (570MB -> 70MB)
> 
> Hi,
> 
> To be honest, this is also my question. I understand the importance of your PR, but I don't want to risk problems with the application. Even if it's just a simple click, have you tested its use in your environment? Another point that bothers me is Java. I know it won't necessarily stop launching an app with which it isn't fully functional and could simply cause crashes or unexpected behavior. That's what I want to avoid. Otherwise, the idea behind your PR seems good to me, but it requires testing.
> 
> Best Regards

The JDK (Java Development Kit) is usually in use when developing, in this case we don't develop, we just need to run the app, the JRE (Java Runtime Environment) make sense. I have been testing the app and I do not have any issue so far.

Waiting for your green light before merging.
