From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] netbox: 4.1.3 -> 4.1.10
Date: Wed, 25 Dec 2024 02:39:28 +0000
Message-ID: <368036.c2561560414@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036#issuecomment-2561560414
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An overview of where nixpkgs is and what netbox requires (satisfied-ish versions were skipped):
| Dependency | netbox requirement | nixpkgs master | note |
|  - | - | - | - |
| django-rq | 3.0 | 2.10.1 | This is due to rq v2, which is breaking. |
| django-cors-headers | 4.6.0 | 4.4.0 | Not breaking but out of date |
| django-htmx | 1.19.0 | 1.21.0 | likely not important |
| django-taggit | 6.1.0 | 5.0.1 | 
| drf-spectacular | 0.28.0 | 0.27.2 | This adds some django 5.1 support based on the release notes |
| drf-spectacular-sidecar | 2024.12.1 | 2023.9.1 |
| ~~nh3~~ | 0.2.20 | 0.2.17 | only on develop, 4.1.10. |
| ~~strawberry-graphql~~ | 0.254.0 | 0.253.1 | only on develop, not 4.1.10 |
| ~~strawberry-django~~ | 0.52.0 | 0.47.1 | only on develop, not 4.1.10
| tablib | 3.7.0 | 3.6.1 |

edit: updates for requirements.txt on tag v4.1.10
