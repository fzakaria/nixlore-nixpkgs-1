From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keila: init at 0.15.1
Date: Fri, 15 Mar 2024 16:10:56 +0000
Message-ID: <296181.c1999990050@nixpkgs.nixlore.dev>
In-Reply-To: <296181@nixpkgs.nixlore.dev>
References: <296181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296181#issuecomment-1999990050
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos service module needs to have the following environment variables configurable:

RELEASE_COOKIE=
SECRET_KEY_BASE="${YOUR_SECRET_KEY}"
DB_URL="postgres://postgres:postgres@postgres/postgres"
URL_HOST="${YOUR_URL_HOST}"
MAILER_SMTP_HOST="${YOUR_MAILER_SMTP_HOST}"
MAILER_SMTP_USER:="${YOUR_MAILER_SMTP_USER}"
MAILER_SMTP_PASSWORD="${YOUR_MAILER_SMTP_PASSWORD}"
