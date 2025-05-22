From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 18.0.0 -> 18.0.1
Date: Thu, 22 May 2025 07:45:27 +0000
Message-ID: <409536.rc2101876096@nixpkgs.nixlore.dev>
In-Reply-To: <409536.rc2101812467@nixpkgs.nixlore.dev>
References: <409536@nixpkgs.nixlore.dev> <409536.rc2101812467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409536#discussion_r2101876096
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
> @@ -333,9 +333,6 @@ gem 'connection_pool', '~> 2.4', feature_category: :shared
>  # Redis session store
>  gem 'redis-actionpack', '~> 5.5.0', feature_category: :redis
>  
> -# Discord integration
> -gem 'discordrb-webhooks', '~> 3.5', require: false, feature_category: :integrations
> -

They removed the gem at least. The integration seems to be there still: https://gitlab.com/gitlab-org/gitlab/-/commit/766fab2ac7e498efda2561ee15a68e59af83e633
