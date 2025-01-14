From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongoc: 1.29.1 -> 1.29.2
Date: Tue, 14 Jan 2025 02:06:32 +0000
Message-ID: <373559.c2588636907@nixpkgs.nixlore.dev>
In-Reply-To: <373559@nixpkgs.nixlore.dev>
References: <373559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373559#issuecomment-2588636907
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       >  WARN  GET https://registry.npmjs.org/aws-sign2/-/aws-sign2-0.7.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/caseless/-/caseless-0.12.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/mime-db/-/mime-db-1.52.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/forever-agent/-/forever-agent-0.6.1.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/asynckit/-/asynckit-0.4.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/http-signature/-/http-signature-1.3.6.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/aws4/-/aws4-1.11.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/assert-plus/-/assert-plus-1.0.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/extend/-/extend-3.0.2.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/form-data/-/form-data-2.3.3.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/delayed-stream/-/delayed-stream-1.0.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/mime-types/-/mime-types-2.1.35.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/combined-stream/-/combined-stream-1.0.8.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  WARN  GET https://registry.npmjs.org/jsprim/-/jsprim-2.0.2.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       >  UNABLE_TO_GET_ISSUER_CERT_LOCALLY  request to https://registry.npmjs.org/@cypress/request/-/request-3.0.1.tgz failed, reason: unable to get local issuer certificate
       >
       > FetchError: request to https://registry.npmjs.org/@cypress/request/-/request-3.0.1.tgz failed, reason: unable to get local issuer certificate
       >     at ClientRequest.<anonymous> (/nix/store/hhprmwazmgvxqff5zpra2bw0cb12f4sl-pnpm-9.15.3/libexec/pnpm/dist/pnpm.cjs:66979:18)
       >     at ClientRequest.emit (node:events:518:28)
       >     at emitErrorEvent (node:_http_client:103:11)
       >     at TLSSocket.socketErrorListener (node:_http_client:506:5)
       >     at TLSSocket.emit (node:events:530:35)
       >     at emitErrorNT (node:internal/streams/destroy:170:8)
       >     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
       >     at process.processTicksAndRejections
```
