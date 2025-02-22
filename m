From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustus: 1.0.0 -> 1.2.0
Date: Sat, 22 Feb 2025 10:19:10 +0000
Message-ID: <382941.c2676134623@nixpkgs.nixlore.dev>
In-Reply-To: <382941@nixpkgs.nixlore.dev>
References: <382941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382941#issuecomment-2676134623
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very weird, the failure on darwin is because of some tests that try to connect to the internet

data_storage::impls::s3_storage::test::test_successfull_create_upload
       >     data_storage::impls::s3_storage::test::test_successfull_delete
       >     data_storage::impls::s3_storage::test::test_successfull_mime
       >     data_storage::impls::s3_storage::test::test_successfull_upload
       >     info_storage::impls::redis_storage::tests::deletion_success
       >     info_storage::impls::redis_storage::tests::success
       >     notifiers::impls::amqp_notifier::tests::success

I'm not sure how the tests pass in linux.
having a look.
